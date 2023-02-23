From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cargo metadata` complains about that `GLIBCXX_3.4.30` was not found
Date: Thu, 23 Feb 2023 18:06:28 +0000
Message-ID: <217880.c1442213151@nixpkgs.nixlore.dev>
In-Reply-To: <217880@nixpkgs.nixlore.dev>
References: <217880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217880#issuecomment-1442213151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you by chance mixing different glibc versions? If so you should check how. Maybe LD_LIBRARY_PATH is impurely drawing in an old version?
