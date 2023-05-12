From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Fri, 12 May 2023 09:32:15 +0000
Message-ID: <226734.c1545458712@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1545458712
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't the oneDNN buildInput for python-onnxruntime somehow be put behind an (inherited?) useOneDNN parameter? not sure how to accomplish that, pretty new to nix still
