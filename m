From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All audio output devices gone after recent update
Date: Tue, 06 Jul 2021 14:13:14 +0000
Message-ID: <128893.c874797288@nixpkgs.nixlore.dev>
In-Reply-To: <128893@nixpkgs.nixlore.dev>
References: <128893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128893#issuecomment-874797288
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @matdsoupe: `replaceRuntimeDependencies` does come with its own drawnbacks and for example it doesn't work if the referenced path can't be found in plain text (eg. if the file is compressed or using some multibyte encoding).
> 
> You can also directly override the dependency on the corresponding package, for example if you use PulseAudio:
> 
> Note however that if an application is bypassing PulseAudio, it will use the old version of `alsa-lib`.

Thank you! Now I better understand! That worked for me!
