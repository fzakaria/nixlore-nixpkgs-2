From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-cloud-cpp: 1.38.0 -> 2.4.0
Date: Thu, 10 Nov 2022 17:50:17 +0000
Message-ID: <198469.c1310667851@nixpkgs.nixlore.dev>
In-Reply-To: <198469@nixpkgs.nixlore.dev>
References: <198469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198469#issuecomment-1310667851
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the only way this builds successfully is by explicitly setting `-DCMAKE_CXX_STANARD=17` in `grpc` and `google-cloud-cpp`, but that also appears to break aarch64 builds and darwin builds.
