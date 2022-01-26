From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatty: 0.4.0 -> 0.6.0
Date: Wed, 26 Jan 2022 20:31:21 +0000
Message-ID: <156791.c1022577582@nixpkgs.nixlore.dev>
In-Reply-To: <156791@nixpkgs.nixlore.dev>
References: <156791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156791#issuecomment-1022577582
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone testing this, please beware:

> This version of Chats updates the database schema and thus once you update to 0.6.0~beta, you shall NOT be able to go back to any older version.  When the db schema is updated, a copy of older version of the db is stored as ~/.purple/chatty/db/chatty-history.db.xxxx (where xxxx is a unix timestamp)
