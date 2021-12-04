From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: use yarn lockfile integrity field whenever possible
Date: Sat, 04 Dec 2021 06:23:31 +0000
Message-ID: <119522.r823242503@nixpkgs.nixlore.dev>
In-Reply-To: <119522@nixpkgs.nixlore.dev>
References: <119522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119522#pullrequestreview-823242503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just spent quite a while trying to find out why a yarn2lock does not like a single dependency in the lockfile. This looks great and can confirm it fixes the issue.

I have fixed the conflict, split it into two commits and cleaned it up a bit.

Also verified that the offline flag works to prevent fetching `sha1`.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
