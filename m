From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black: Disable failing tests on Darwin
Date: Wed, 08 Sep 2021 04:00:09 +0000
Message-ID: <130785.c914892267@nixpkgs.nixlore.dev>
In-Reply-To: <130785@nixpkgs.nixlore.dev>
References: <130785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130785#issuecomment-914892267
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure either. Thanks for providing all the information previously. I take it the issue is still present after #136792?

I was hoping we would get some idea on what kind of system these tests fail and/or figure out the cause but so far it looks like nobody else has been able to reproduce and the tests run fine on hydra. Do you think the issue always happens on 10.13 / High Sierra or is it more isolated? Did by any chance anyone else on High Sierra try to reproduce?

Would most users run the hydra binaries anyway and only have this issue if they make changes to the inputs? Is it still a good idea to disable the tests in this case? If we do disable them I suggest leaving a code comment briefly describing the issue including a link to this PR because the previous comment `# fails on darwin` is not totally accurate for the two tests in question.
