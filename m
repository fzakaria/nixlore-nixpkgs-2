From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rhythmbox Python plugins don't work
Date: Thu, 30 Sep 2021 23:28:56 +0000
Message-ID: <140078.c931777157@nixpkgs.nixlore.dev>
In-Reply-To: <140078@nixpkgs.nixlore.dev>
References: <140078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140078#issuecomment-931777157
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried adding python modules to `propagatedBuildInputs`? Another option to try is adding `python` to dependencies—if I understand correctly, it should have a setup hook to set env variables for python to find its libraries later.
