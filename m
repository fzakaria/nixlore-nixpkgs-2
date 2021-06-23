From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: init at 1.7.6
Date: Wed, 23 Jun 2021 21:07:43 +0000
Message-ID: <127880.c867160001@nixpkgs.nixlore.dev>
In-Reply-To: <127880@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880#issuecomment-867160001
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One the changes to testing framework broke the build.

Seems to be the empty `checkInputs`. At least the `pythonImportChecks` work for me. Unfortunately I cannot narrow it down easily. I can't find any machine in the office where the test ever run correctly, while ofBorg apparently built them correctly :grimacing:
