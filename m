From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Thu, 02 Mar 2023 15:42:14 +0000
Message-ID: <219166.c1452078934@nixpkgs.nixlore.dev>
In-Reply-To: <219166@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#issuecomment-1452078934
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am happy to have this amount of complexity in the wrapper (as iterations there have laughable overhead in comparison with the main expression), but if this is a list that needs maintaining, I am fine if you merge your version moving the presumably stable JAVA_HOME part into the main expression. Does some simple passthru trick let us do this thing mostly for free or not?
