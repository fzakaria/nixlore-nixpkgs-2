From: "ErikMcClure" <ErikMcClure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM: Invalid value for `LLVM_INSTALL_PREFIX` due to incorrect number of `get_filename_component` lines in `LLVMConfig.cmake`
Date: Mon, 14 Jun 2021 06:46:39 +0000
Message-ID: <126583.c860424451@nixpkgs.nixlore.dev>
In-Reply-To: <126583@nixpkgs.nixlore.dev>
References: <126583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126583#issuecomment-860424451
X-GitHub-Login: ErikMcClure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not what the `LLVM_INSTALL_PREFIX` means in a traditional LLVM install. I'm not sure what you mean by "LLVM subdirs", are there other cmake variables that terra could use instead?
