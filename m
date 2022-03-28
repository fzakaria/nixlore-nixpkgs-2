From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.tensorflow-tensorboard` build failure on x86_64-linux as of `390ace73`
Date: Mon, 28 Mar 2022 05:38:04 +0000
Message-ID: <166020.c1080215694@nixpkgs.nixlore.dev>
In-Reply-To: <166020@nixpkgs.nixlore.dev>
References: <166020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166020#issuecomment-1080215694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure why you did a bisect. From the error message it should be clear that the version number of google-cloud-oauthlib is not in that range and then you can check the version number of the package and you immediately know that the update caused it.

---

I thought I manually verified that the guild failures where caused by flaky network again but I mist have missed something. Let me retry that later and drop the overly aggressive pins in the process.

---

PS: Please don't create so many issues about this the next time before knowing what the root cause is. If we are realistic then no one will ever take a look at them after a few days.
