From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rublk: init at 0.2.19
Date: Mon, 14 Dec 2026 03:45:11 +0000
Message-ID: <601706.c7686863930@nixpkgs.nixlore.dev>
In-Reply-To: <601706@nixpkgs.nixlore.dev>
References: <601706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601706#issuecomment-7686863930
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Thanks for letting me know

On Sun, Dec 13, 2026 at 7:38 PM Skye Soss ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> <https://github.com/NixOS/nixpkgs/pull/601706#discussion_r4908057380>
> ------------------------------
>
> In pkgs/by-name/ru/rublk/package.nix
> <https://github.com/NixOS/nixpkgs/pull/601706#discussion_r4908057380>:
>
> > +    owner = "ublk-org";
> > +    repo = "rublk";
> > +    tag = "v${finalAttrs.version}";
> > +    hash = "sha256-1fVxfVB7wg8INsqe+DNRzOz4MAD+/QXDGzlqhbCFSBk=";
> > +  };
> > +
> > +  cargoHash = "sha256-rWE6eAUup5W5MEYiZ8MbBzSoyo8IqtiFVGQcnSH8WCo=";
> > +
> > +  nativeBuildInputs = [
> > +    rustPlatform.bindgenHook
> > +    autoPatchelfHook
> > +  ];
> > +
> > +  buildInputs = [ libgcc ];
> > +
> > +  runtimeDependencies = [ ocl-icd ];
>
> dlopened -- it depends on opencl3 <https://crates.io/crates/opencl3>
> which ends up calling dlopen
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/601706#discussion_r4908057380> or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6JYTX7U45OZECNVYND555OCPBFGORXXA2LDOOKIFJLWMFWHKZNHGQ2TIMRXGE3KI5DZOBS2U4TFOBXXG2LUN5ZHTAVFOZQWY5LFVI3DGMRUGM3TQNBSG2SHI6LQMWZXA5LMNRPXEZLROVSXG5C7OJSXM2LFO6BKK5TBNR2WLKRVHAYDCNBRGQYTQN5EOR4XAZNMOB2WY3C7OJSXC5LFON2IFJLWMFWHKZNKGY4TONRUGM4DGNRYUR2HS4DFUVUXG43VMWVGC5DUOJUWE5LUMVZZJAVFOZQWY5LFUR2HE5LFURXGC3LFXN2GQ4TFMFSF64DBOJ2GSY3JOBQW45C7MFRXI2LWNF2HTAVFOZQWY5LFVRYHK3DML5ZGK4LVMVZXJJDOMFWWLK3UNBZGKYLEL52HS4DFQKSXMYLMOVS2I5DSOVS2I3TBNVS2453BORRWQX3BMN2GS5TJOR4YFJLWMFWHKZNIGMYDQMBWGE3TTJDOMFWWLKDBMN2G64S7NFSKO5DSNFTWOZLSWVYHK3DML5ZGK4LVMVZXIX3SMV3GSZLXMVSKY43VMJVGKY3UL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXO>
> .
> You are receiving this email because you were mentioned.
>
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>
> .
>
>
