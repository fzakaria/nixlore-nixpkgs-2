From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-system-extensions: WIP
Date: Sat, 04 Dec 2021 00:25:56 +0000
Message-ID: <148235.c985926638@nixpkgs.nixlore.dev>
In-Reply-To: <148235@nixpkgs.nixlore.dev>
References: <148235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148235#issuecomment-985926638
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 : Thanks for the example, I was wondering how you would handle getting a feedback post you key-presses. Using the "save as" side effect was quite crafty. I will have to think about something like this to validate extensions functionality. Clearly some extensions change the editor text so I would be able to re-use the same save trick.
