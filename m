From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid symlinking to /bin when building singularity containers (or warn on clashes)
Date: Tue, 02 Feb 2021 15:14:40 +0000
Message-ID: <93122.c771705693@nixpkgs.nixlore.dev>
In-Reply-To: <93122@nixpkgs.nixlore.dev>
References: <93122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93122#issuecomment-771705693
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about constructing a `${name}.def` file on-the-fly during build time and `sungularity build` it?
