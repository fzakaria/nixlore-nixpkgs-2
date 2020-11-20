From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update minizinc, clean expression
Date: Fri, 20 Nov 2020 01:11:48 +0000
Message-ID: <104331.c730756983@nixpkgs.nixlore.dev>
In-Reply-To: <104331@nixpkgs.nixlore.dev>
References: <104331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104331#issuecomment-730756983
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetching submodules now needs to be enabled due to https://github.com/MiniZinc/MiniZincIDE/issues/116 .
This requires adding `fetchSubmodules = true;` to minizincide.
