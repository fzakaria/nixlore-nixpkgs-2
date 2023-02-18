From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickgui: init at 1.2.8
Date: Sat, 18 Feb 2023 05:27:35 +0000
Message-ID: <216843.c1435489294@nixpkgs.nixlore.dev>
In-Reply-To: <216843@nixpkgs.nixlore.dev>
References: <216843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216843#issuecomment-1435489294
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heyimnova

Welcome to Nixpkgs! I will be your guide!

In Nixpkgs, the pull requests follow the model below:

- The first commit includes you to the maintainers file.
   - It must be titled `maintainers: add <your name>`
   - Ideally, you do this once and then forget

- The second commit includes the expression you are writing
  - It should be titled `<appname>: init at <version>`
  - `<appname>` should be all lowercase (there are some exceptions)
  - `<version>` should start with a digit (except when picking a specific Git commit, in which you will use `unstable-YYYY-MM-DD`)
  - Optionally, the commit message should contain a description of the app.

----------

That being said, use `git squash` to make your contribution follow the guide above.

If any doubt, drop me a ping!
