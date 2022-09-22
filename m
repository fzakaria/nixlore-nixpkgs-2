From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writePSQLFile: init
Date: Thu, 22 Sep 2022 09:34:46 +0000
Message-ID: <191090.c1254773340@nixpkgs.nixlore.dev>
In-Reply-To: <191090@nixpkgs.nixlore.dev>
References: <191090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191090#issuecomment-1254773340
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does postgresql not have a static check mode, where the file is just checked for whether the engine would accept it? I feel like loading it into a temporary database might not work for a lot of files (e.g. you can’t run any `UPDATE`s without already having a table set up).
