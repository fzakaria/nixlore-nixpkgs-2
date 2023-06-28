From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.3.2
Date: Wed, 28 Jun 2023 16:31:31 +0000
Message-ID: <240375.c1611743812@nixpkgs.nixlore.dev>
In-Reply-To: <240375@nixpkgs.nixlore.dev>
References: <240375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240375#issuecomment-1611743812
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I explored building from source, but [standalone-cli](https://github.com/tailwindlabs/tailwindcss/blob/6722e78b35c70ac4b1bd4060f9cda9019f326241/standalone-cli/package.json) uses [vercel/pkg](https://github.com/vercel/pkg) which expects to either downloads nodejs base binaries or build them from the nodejs source. I decided I had better things to do.
