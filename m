From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Mon, 22 May 2023 15:43:51 +0000
Message-ID: <231548.c1557458622@nixpkgs.nixlore.dev>
In-Reply-To: <231548@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#issuecomment-1557458622
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is technically now ZHF (#230712) as it unbreaks `python310Packages.hickle`, but I can cherry-pick this into a separate PR if desired.

Smuggling `qcodes` into 23.5 by means of this PR would actually save me the headache of mixing `nixpkgs-unstable` into our flakes for the following year ^^

  * @bcdarwin I've added `format` (as well as `disabled` and imports check) into all packages, including `hickle`. Because I've used `nixpkgs-fmt` routinly, the hickle commit has a bit of extra formatting changes - let me know if this is an issue.
  * @SuperSandro2000 thank you for your thorough inspection. I think I have addressed all the points now.
