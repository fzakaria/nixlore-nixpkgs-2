From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Wed, 17 May 2023 19:22:25 +0000
Message-ID: <226088.c1551932847@nixpkgs.nixlore.dev>
In-Reply-To: <226088@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#issuecomment-1551932847
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well done! Working on a release notes PR right now.

On Wed, May 17, 2023 at 12:20:11PM -0700, Naïm Favier wrote:
> @ncfavier commented on this pull request.
> 
> 
> 
> > @@ -530,6 +520,10 @@ in {
>        This option was removed because Syncthing now has the inotify functionality included under the name "fswatcher".
>        It can be enabled on a per-folder basis through the web interface.
>      '')
> +    (mkRenamedOptionModule [ "services" "syncthing" "extraOptions" ] [ "services" "syncthing" "settings" ])
> +    (mkRenamedOptionModule [ "services" "syncthing" "folders" ] [ "services" "syncthing" "settings" "folders" ])
> 
> I've added an assertion in https://github.com/NixOS/nixpkgs/pull/232439. We can't use the module system for this because of https://github.com/NixOS/nixpkgs/issues/96006.
> 
> Could you open a PR for the release note entry?
> 
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1196962122
> You are receiving this because you modified the open/close state.
> 
> Message ID: ***@***.***>
