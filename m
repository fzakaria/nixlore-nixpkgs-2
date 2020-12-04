From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix firefox wrapper
Date: Fri, 04 Dec 2020 11:52:49 +0000
Message-ID: <105796.c738742783@nixpkgs.nixlore.dev>
In-Reply-To: <105796@nixpkgs.nixlore.dev>
References: <105796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105796#issuecomment-738742783
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> question: I have tried to use your MR yesterday without this fix and my manual extensions were gone. I've tried to rebuild with this fix and they are still gone. Are they gone forever (i.e., do I need to reinstall them) or they are just hidden and I can recover them ?
> (or 3rd possiblity, I used the wrapped firefox within the home-manager module that does its own configuration too, maybe they clashed ?).
> `ls -lt ~/.mozilla/firefox/q1pprbmm.default/extensions` shows me only the extension configured via nix so I suppose they are gone (not an issue, I have just a handful of them)

Yes they are gone, but the addon config data is still there so after reinstalling them manually it should just work
