From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent does not include integration/plugins
Date: Sat, 20 May 2023 22:32:22 +0000
Message-ID: <222932.c1556032019@nixpkgs.nixlore.dev>
In-Reply-To: <222932@nixpkgs.nixlore.dev>
References: <222932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222932#issuecomment-1556032019
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that, to get this to run for me, nixpkgs needed an overlay specifying that all packages wanting python would get python3.

@ketzacoatl, are you on an older release of nixpkgs? `python` has been set to `python3` for the datadog integrations since `21.11`.
