From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sage cannot start Jupyter notebook
Date: Sun, 08 Oct 2023 17:51:04 +0000
Message-ID: <258458.c1752116579@nixpkgs.nixlore.dev>
In-Reply-To: <258458@nixpkgs.nixlore.dev>
References: <258458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258458#issuecomment-1752116579
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a consequence of the `notebook` upgrade in 690e58e11de69953a1e76d0b9cc5f8caee63badd, I will see if there is an option better than waiting for sagemath/sage#36129.

@Wulfsta Is `sage -n nbclassic` an acceptable alternative?
