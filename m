From: "F-Joachim" <F-Joachim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cntlm: does not work properly compared to Ubuntu
Date: Thu, 27 Mar 2025 06:07:17 +0000
Message-ID: <146097.c2756838997@nixpkgs.nixlore.dev>
In-Reply-To: <146097@nixpkgs.nixlore.dev>
References: <146097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146097#issuecomment-2756838997
X-GitHub-Login: F-Joachim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @carlosdagos - Yes, you're absolutely right. The issue has nothing to do with the package. It seems that our company NTLM server blocks requests if too many of them come from the same hostname. And that exactly the case if you install NixOS from scratch with the hostname `nixos` 😊 Setting the `Workstation` property (to your real hostname for example) in the cntlm config solves the problem.
