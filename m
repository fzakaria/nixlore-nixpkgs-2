From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Fri, 29 Sep 2023 14:26:11 +0000
Message-ID: <257351.c1740981257@nixpkgs.nixlore.dev>
In-Reply-To: <257351@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#issuecomment-1740981257
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now updated this to use `_internalIsEmptyBaseless`, I liked this one the most. I'd rather not bikeshed over the name any longer, this is not exposed in the API so it can also be changed later if desired.

Furthermore, I added a section to the design document explaining why such a value is needed and the problem with alternatives. Valentin also confirmed in a meeting that he agrees with this being needed.

I think this is ready to be merged, and unless there are any complaints in the next couple days I'll merge this myself.
