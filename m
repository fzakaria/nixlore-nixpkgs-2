From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php drops mysqli plugin after several httpd reloads
Date: Tue, 31 May 2022 19:00:23 +0000
Message-ID: <175630.c1142535411@nixpkgs.nixlore.dev>
In-Reply-To: <175630@nixpkgs.nixlore.dev>
References: <175630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175630#issuecomment-1142535411
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. echo "<?php mysqli_report(0); print 'OK';" > /your/web/root/test.php

What does `phpinfo()` say? Is that listing `mysqli`?
