From: "hoidOS" <hoidOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: error: value is null while a Boolean was expected
Date: Tue, 30 May 2023 07:05:33 +0000
Message-ID: <234948.c1567880314@nixpkgs.nixlore.dev>
In-Reply-To: <234948@nixpkgs.nixlore.dev>
References: <234948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234948#issuecomment-1567880314
X-GitHub-Login: hoidOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the debug option the build stops at:

```
checking access to '/nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/generators.nix'
evaluating file '/nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/generators.nix'
setting 'homeConfigurations.USER.activationPackage.drvPath' to failed
error: value is null while a Boolean was expected
```
