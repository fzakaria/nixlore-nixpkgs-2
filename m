From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 01:34:25 +0000
Message-ID: <222376.c1478802255@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478802255
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry but what you've pushed doesn't change what I said above, this isn't going to be merged. Closing.

I think a lot of the concern you had was that it didn't work with the update script in the past, correct? This PR made it work with the update script without breaking existing functionality, retrieving the latest version. It'd also be possible to reuse this code for almost any repository that happens to be hosted on GitHub by simply adding a few values to the array in the shell script.

Because the update-packages script would be able to fetch all of the relevant values, it could update packages.json using the existing workflow, making it fairly easy for this provider to be maintained.

I'd love for you to reconsider.
