From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] QtRvSim: init at 0.9.1
Date: Fri, 11 Mar 2022 13:51:33 +0000
Message-ID: <163128.c1065132665@nixpkgs.nixlore.dev>
In-Reply-To: <163128@nixpkgs.nixlore.dev>
References: <163128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163128#issuecomment-1065132665
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But having an absolute path in .desktop is not required for inclusion into nixpkgs. It's only nice to have for people using multiple versions. And usually, those people can use the command line, so feel free to ignore that suggestion.

I learned recently that absolute paths actually break some stuff on Plasma, see https://github.com/NixOS/nixpkgs/pull/163468#event-6211981066. It does seem like a better solution to me if multiple versions are commonly used though as you said.
