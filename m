From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-ls: init at 0.67.0
Date: Sun, 17 Jan 2021 22:17:41 +0000
Message-ID: <107424.c761890031@nixpkgs.nixlore.dev>
In-Reply-To: <107424@nixpkgs.nixlore.dev>
References: <107424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107424#issuecomment-761890031
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matt-snider thanks for taking a look! Based on your comments I did some updates, I also added more comments in the script to make it easier to understand how it works, hopefully is more clear now.
I hope to get the java LS added, I don't care which PR is merged, if you find something useful in my PR, feel free to take it. My only concern is that currently in your version, using `makeWrapper`, the final script doesn't seem too flexible (at least I didn't get how to override the default options)
