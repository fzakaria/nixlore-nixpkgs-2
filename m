From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Tue, 03 Oct 2023 15:08:32 +0000
Message-ID: <257351.c1745176088@nixpkgs.nixlore.dev>
In-Reply-To: <257351@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#issuecomment-1745176088
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In PM's @fricklerhandwerk made the suggestion to call it `..withoutBase` or `..noBase` instead. That sounds good to me, so I now changed it to `_internalIsEmptyWithoutBase`.
