From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Sat, 21 May 2022 12:25:04 +0000
Message-ID: <168168.rc878689836@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc877870217@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc877870217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r878689836
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -226,7 +226,7 @@ sub parseUser {
>      if ($u->{createHome}) {
>          make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home} and ! $is_dry;

I've changed the code to directly set the permissions as you suggest.
