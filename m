From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Tue, 12 Apr 2022 20:27:42 +0000
Message-ID: <165477.c1097183889@nixpkgs.nixlore.dev>
In-Reply-To: <165477@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#issuecomment-1097183889
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...add better do some tests with the generated dcm2niix to see if it OpenJPEG v2.4 works properly. I think dcm_qa has related test sample in it?

If the script in [dcm_qa](https://github.com/neurolabusc/dcm_qa) is a solid, reproducible test case, I can add an automated test that we can trigger any time Hydra (NixOS CI system) rebuilds the package. Also, I see there are a lot of "QA" repositories on Chris's GitHub. If you can provide a list of the current ones, we can run through all of them. Although, I think it'd be worth doing that in a separate pull request (which I'm happy to open).
