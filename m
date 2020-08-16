From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Chatty and feedbackd
Date: Sun, 16 Aug 2020 12:02:21 +0000
Message-ID: <94820.c674518134@nixpkgs.nixlore.dev>
In-Reply-To: <94820@nixpkgs.nixlore.dev>
References: <94820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94820#issuecomment-674518134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `feedbackd` does not seem to compile gsettings schemas. And also it does have a dbus service so it will not work without being installed globally (e.g. using a module).
