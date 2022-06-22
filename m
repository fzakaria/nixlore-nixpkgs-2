From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn-mono: init at 1.37.17
Date: Wed, 22 Jun 2022 07:40:59 +0000
Message-ID: <177962.c1162760715@nixpkgs.nixlore.dev>
In-Reply-To: <177962@nixpkgs.nixlore.dev>
References: <177962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177962#issuecomment-1162760715
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's great.  IMO the IDE plugins are a mess in Unity right now.  There are three of them that all generate project files in the same format but without any shared code :|.  I'd toyed with the idea of forking the rider plugin to make something that would work out of the box with other omnisharp tools, but so far the `rider` shim has been manageable.  There's also no way to install per -user packages afaik, which makes it cumbersome to add new IDE plugins.
