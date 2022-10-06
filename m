From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for singularity-tools definition files
Date: Thu, 06 Oct 2022 21:57:20 +0000
Message-ID: <194789.c1270740127@nixpkgs.nixlore.dev>
In-Reply-To: <194789@nixpkgs.nixlore.dev>
References: <194789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194789#issuecomment-1270740127
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a particular motivation or use case we could think about? Definition files aren't useful for the way singularity-tools works as we build the container directly rather than having singularity do so. Most of what the definition files allow you to do is achievable with the root script.
