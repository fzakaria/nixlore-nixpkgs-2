From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nextcloud26: init at 26.0.0
Date: Tue, 21 Mar 2023 16:08:13 +0000
Message-ID: <222372.c1478128658@nixpkgs.nixlore.dev>
In-Reply-To: <222372@nixpkgs.nixlore.dev>
References: <222372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222372#issuecomment-1478128658
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the "remove custom dbuser creation" patch isn't required anymore for 26, you can now disable that behavior by setting `NC_setup_create_db_user=false` during setup or add `"setup_create_db_user" => false` to config.php before setup.

Thank you for the remark!
