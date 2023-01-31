From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/teams: add figsoda, tjni, and winter to rust
Date: Tue, 31 Jan 2023 02:44:32 +0000
Message-ID: <213697.rc1091370891@nixpkgs.nixlore.dev>
In-Reply-To: <213697.patch.570199d332c5@nixpkgs.nixlore.dev>
References: <213697@nixpkgs.nixlore.dev> <213697.patch.570199d332c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213697#discussion_r1091370891
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -699,8 +699,11 @@ with lib.maintainers; {
>    rust = {
>      members = [
>        andir

Don't think I knew that this team existed, must have been generated from codeowners.

Please remove `andir`, they removed themselves treewide in 31e5b8dc2198eacec3e009e21fc8226486aa674e, I think they're only listed here because they used to be a codeowner.
