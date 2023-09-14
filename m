From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv fails if Gemfile uses File.read to read ruby version from .ruby-version
Date: Thu, 14 Sep 2023 14:58:52 +0000
Message-ID: <181693.c1719624402@nixpkgs.nixlore.dev>
In-Reply-To: <181693@nixpkgs.nixlore.dev>
References: <181693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181693#issuecomment-1719624402
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cumber you can use the extraConfigPaths, ej. `extraConfigPaths = [ "${./.}/.ruby-version" ];`. I have verified the option works for the scenario described. The option was added after this issue but it was never linked. Can you verify that it works for you? If so should we close this issue?
