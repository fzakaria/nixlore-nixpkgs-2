From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Fri, 25 Jun 2021 14:48:11 +0000
Message-ID: <113317.c868553571@nixpkgs.nixlore.dev>
In-Reply-To: <113317@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#issuecomment-868553571
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks jtojnar for your tipp. But I thinks these kind of tests work for python and haskell, but not for ruby gem packaged via bundlerEnv or bundlerApp. 
And adding the lines 
```ruby
 passthru.doInstallCheck = true;
  passthru.installCheckPhase = ''
   echo doInstallCheck is true
  '';
```
Did not produce any output neither.
