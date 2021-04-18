From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vsftpd: add userlist type
Date: Sun, 18 Apr 2021 12:00:51 +0000
Message-ID: <111441.r638323381@nixpkgs.nixlore.dev>
In-Reply-To: <111441@nixpkgs.nixlore.dev>
References: <111441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111441#pullrequestreview-638323381
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe the assertion won't work, since we override userListFile in this package if someone sets userList. However, the check will still happen without the assertion since you wouldn't be able to merge in another userListFile.
