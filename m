From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blop-plugins: init at 0.2.8
Date: Fri, 21 Jan 2022 09:07:28 +0000
Message-ID: <152820.c1018315050@nixpkgs.nixlore.dev>
In-Reply-To: <152820@nixpkgs.nixlore.dev>
References: <152820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152820#issuecomment-1018315050
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think it's really GPLv2. I'll update the PR

Jan 20, 2022 18:54:32 Ivv ***@***.***>:

> ***@***.**** requested changes on this pull request.
> 
> ----------------------------------------
> 
> In pkgs/applications/audio/blop-plugins/default.nix[https://github.com/NixOS/nixpkgs/pull/152820#discussion_r789011798]:
> 
>> +    "--with-ladspa-plugin-dir=$(out)/lib/ladspa"
> +    "--with-ladspa-prefix=${ladspa-sdk}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "BLOP LADSPA plugins";
> +    longDescription = ''
> +        BLOP comprises a set of LADSPA plugins that generate bandlimited sawtooth, square,
> +        variable pulse and slope-variable triangle waves, principally for use with one of
> +        the many modular software synthesisers available. They are wavetable based, and
> +        are designed to produce output with harmonic content as high as possible over a
> +        wide pitch range. Additionally, there are a few extra plugins to assist in
> +        building synthesis networks.
> +    '';
> +    homepage = "http://blop.sourceforge.net/index.html";
> +    license = licenses.gpl3;
> 
> is this *gpl3Only* or *gpl3Plus*?
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/152820#pullrequestreview-858607607], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AAAUX2FJTAD42OPKWO3ARBTUXBD5NANCNFSM5LAND3KQ].
> Triage notifications on the go with GitHub Mobile for iOS[https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675] or Android[https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub].
> You are receiving this because you authored the thread. [data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEEAAABBCAYAAACO98lFAAAAAXNSR0IArs4c6QAAAARzQklUCAgICHwIZIgAAAAnSURBVHic7cEBDQAAAMKg909tDjegAAAAAAAAAAAAAAAAAAAAALg3QkUAAR85m+QAAAAASUVORK5CYII=###24x24:true###][Tracking image][https://github.com/notifications/beacon/AAAUX2ANXUGPCB7M5V26G4LUXBD5NA5CNFSM5LAND3K2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOGMWU75Y.gif]
>
