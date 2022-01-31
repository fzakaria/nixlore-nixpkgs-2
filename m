From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> 0.6.17
Date: Mon, 31 Jan 2022 20:18:44 +0000
Message-ID: <157251.c1026171365@nixpkgs.nixlore.dev>
In-Reply-To: <157251@nixpkgs.nixlore.dev>
References: <157251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157251#issuecomment-1026171365
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question @IvarWithoutBones, are you the maintainer for this pakcage? It looks like that in the default.nix

I am!

> Error when opening the file browser:
> `(nuclear:2): GLib-GIO-ERROR **: 11:05:34.566: No GSettings schemas are installed on the system`

This should be fixable by adding `wrapGAppsHook` to `nativeBuildInputs`. @jakobneufeld would you mind adding that?

Not entirely sure about the error above though.
