From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add package option
Date: Mon, 24 Jul 2023 17:08:33 +0000
Message-ID: <219700.c1648287363@nixpkgs.nixlore.dev>
In-Reply-To: <219700@nixpkgs.nixlore.dev>
References: <219700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219700#issuecomment-1648287363
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrabulinski I know that `package` is used across Nixpkgs. Linking the occurences is not helpful as you could also point at the modules that don't have the option as a counter argument. But your reference to `mkPackageOptionMD` actually brought me to [some piece of written guideline](https://github.com/NixOS/nixpkgs/blob/9da8193c08def95294724aecb2059475d959d8d7/nixos/doc/manual/development/option-declarations.section.md#mkpackageoption-mkpackageoptionmd-sec-option-declarations-util-mkpackageoption), even though it is not very specific.

> Note: You shouldn’t necessarily make package options for all of your modules. You can always overwrite a specific package throughout nixpkgs by using [nixpkgs overlays](https://nixos.org/manual/nixpkgs/stable/#chap-overlays).

@max-privatevoid My point was that adding an option increases costs for everybody. Adding an Overlay only increases costs for the user that needs it.

I'm a bit surprised by the attention this long closed PR is getting. Are you three all interested in an `package` option for kanidm specifically, or is it just about discussing wether package options are viable in general? In the first case I guess we can add it, if it really makes your life easier. In the latter case I'd advise you to seek out the aproppriate mechanisms for building community consensus, e.g. by opening an RFC.
