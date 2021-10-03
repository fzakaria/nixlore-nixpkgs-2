From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ethminer/amdgpu ring sdma0 timeout
Date: Sun, 03 Oct 2021 16:22:27 +0000
Message-ID: <111189.c932982517@nixpkgs.nixlore.dev>
In-Reply-To: <111189@nixpkgs.nixlore.dev>
References: <111189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111189#issuecomment-932982517
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieracDelta sorry for being unresponsive, I've been busy recently.  I believe I was able to fix this by setting `hardware.cpu.amd.updateMicrocode = true;`.  Let me know if that works for you.
