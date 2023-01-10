From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Tue, 10 Jan 2023 09:50:34 +0000
Message-ID: <208983.c1376992204@nixpkgs.nixlore.dev>
In-Reply-To: <208983@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#issuecomment-1376992204
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased to master and added a note about which files to edit to the akkoma module. looks like that one was generated from MD but didn't have the comment? very nice that it wasn't xml, anyway!

what do you think? we'd say fixing example language tags is best done when we can skip docbook altogether. adding more filters doesn't feel quite right, especially since we (probably) can't even use pandoc for the final nixos manual build from markdown :slightly_frowning_face:
