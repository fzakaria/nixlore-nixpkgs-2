From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt a convention for a *persistent* mutable systemd unit directory.
Date: Wed, 14 Apr 2021 07:30:30 +0000
Message-ID: <119306.c819297247@nixpkgs.nixlore.dev>
In-Reply-To: <119306@nixpkgs.nixlore.dev>
References: <119306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119306#issuecomment-819297247
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse no, they aren't; another way to say it is that the declarative container unit template accidentally ended up being an unintended fallback that is now active for extra-container because `/etc/systemd-mutable` is ignored.
