From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Tue, 09 Feb 2021 02:30:23 +0000
Message-ID: <108562.c775610111@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-775610111
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How should I go about running tests, if at all? 
Octave requires a package be built **and** installed before being able to run tests on it.
This means that there is no way to run the tests during the compilation of the packages. I already have a script that runs tests for all packages that have been installed, but I'm not sure that we want to run tests on all packages specified every time someone creates an new environment with new octave packages.

Is there a way to have these tests always be run on hydra, and the end-user can specify if they want to run tests on their package/environment?
