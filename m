From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-{ea,mainline}: {2901,1131} -> {2907,1137}
Date: Thu, 18 Aug 2022 20:17:20 +0000
Message-ID: <186683.c1219918469@nixpkgs.nixlore.dev>
In-Reply-To: <186683@nixpkgs.nixlore.dev>
References: <186683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186683#issuecomment-1219918469
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for renaming the early access package, it looks like only the AUR calls it yuzu-early-access (though also no one besides nixpkgs calls it yuzu-ea), but it certainly also makes it clearer what it is.

Yeah, I noticed after placing that comments that "all other package repositories" really doesnt hold up :sweat_smile: 

> Also, because you mentioned this in https://github.com/NixOS/nixpkgs/pull/187070: Maybe we could add --set QT_QPA_PLATFORM xcb to the makeWrapper arguments to simplify running it from Wayland (where often the platform is forced to wayland or wayland-egl)?

Good idea, thanks for the suggestion! I've added the environment variable. Also switched our `makeWrapper` flags to `qtWrapperArgs` to avoid double wrapping.
