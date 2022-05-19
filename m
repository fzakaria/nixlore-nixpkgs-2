From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: remove dependency on valgrind
Date: Thu, 19 May 2022 17:27:48 +0000
Message-ID: <173558.c1131989072@nixpkgs.nixlore.dev>
In-Reply-To: <173558@nixpkgs.nixlore.dev>
References: <173558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173558#issuecomment-1131989072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

valgrind is used for testing which we are not doing (but we should) and debugging which usually requires additional tools we don't install by default.
