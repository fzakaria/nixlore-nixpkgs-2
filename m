From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ackee: init at 3.1.1
Date: Wed, 13 Oct 2021 19:52:50 +0000
Message-ID: <122822.c942666983@nixpkgs.nixlore.dev>
In-Reply-To: <122822@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822#issuecomment-942666983
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not really working anymore, `mkYarnPackage` somehow pulls in the wrong version of a dependency (which is in use for a dependency but should not be used by the main package).
