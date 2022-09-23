From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UnityHub new 3.0 package change
Date: Fri, 23 Sep 2022 03:23:40 +0000
Message-ID: <176783.c1255762215@nixpkgs.nixlore.dev>
In-Reply-To: <176783@nixpkgs.nixlore.dev>
References: <176783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176783#issuecomment-1255762215
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully the final bit of the saga, it turns out the GTK issue I had isn't unique to NixOS, it occurs on other distros too, see the [Unity bug report](https://issuetracker.unity3d.com/issues/linux-editor-crashes-at-burst-signal-handler-when-opening-floating-windows).

In that case, it seems my derivation for the updated Unity Hub is working properly in all other regards, and can be found [here](https://github.com/huantianad/nixos-config/blob/main/packages/unityhub.nix). All the `extraLibs` need to be cleaned up, I may have added a few unnecessary ones, and there's a lot of leftover testing with the QML paths :sweat_smile:. If it looks good, perhaps we can update Unity Hub in nixpkgs too?

I've also made a [gist](https://gist.github.com/huantianad/7c2fcd56d6f60c7a936ed37fbfb24ed6) describing how to use Rider with Unity on NixOS as well, might help someone out.
