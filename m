From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added out-of-date package reports to github templates
Date: Wed, 21 Oct 2020 10:28:44 +0000
Message-ID: <100482.c713471774@nixpkgs.nixlore.dev>
In-Reply-To: <100482@nixpkgs.nixlore.dev>
References: <100482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100482#issuecomment-713471774
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, sorry for the late response, I'm happy that you like it!
And thanks for your suggestions!

I'm going to add a "nix search name:" line under the "project name" section, add a checkbox for verifying that the issuer checks the master branch of the github repo to avoid situations where the package is already being treated by hydra but is not at completion.
the user should also check the opened pull requests of the github repo, I'm going to do some markdown comment trickery to incentivize the user to review the pull request that he might have found.
I'm also going to drop a comment for the reviewer under the notify maintaner part to make them aware that the issue reporter should be the pull request reviewer.

Btw, I don't really know who r-ryantm is. Do I have to do something special for the "funnelled to r-ryantm" part to happen?
Also, can the "issue reporter assigned as reviewer for the created PR" part be automatized?
