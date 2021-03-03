From: "jmatsushita" <jmatsushita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Wed, 03 Mar 2021 14:36:17 +0000
Message-ID: <106901.c789758548@nixpkgs.nixlore.dev>
In-Reply-To: <106901@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#issuecomment-789758548
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, the build from source worked on Darwin and the following test plus a `helm secrets dec` test also worked:
```
helm plugin list
helm s3 --help
helm diff --help
``` 
I guess the box can be checked. Not sure about the github OfBorg review system... @arianvp ?
```
Built on platform(s)
 - [ ] NixOS
 - [ ] macOS
```
