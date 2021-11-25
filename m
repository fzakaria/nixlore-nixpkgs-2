From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Add moduleType parameter
Date: Thu, 25 Nov 2021 17:50:29 +0000
Message-ID: <147000.c979385579@nixpkgs.nixlore.dev>
In-Reply-To: <147000@nixpkgs.nixlore.dev>
References: <147000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147000#issuecomment-979385579
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoa this is a highly specific use case, and strangely expressive.
However, as the test case demonstrate, there is a high risk of infinite recursions, if there is no override of the variant value to prevent such recursion.

Do you have examples where this might be used?
