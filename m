From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud27: 27.1.1 -> 27.1.2
Date: Fri, 06 Oct 2023 13:17:07 +0000
Message-ID: <259348.c1750667696@nixpkgs.nixlore.dev>
In-Reply-To: <259348@nixpkgs.nixlore.dev>
References: <259348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259348#issuecomment-1750667696
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sucessfully deployed and it's working. But I get the following warning in the admin overview page:


> Your web server is not properly set up to resolve "/ocm-provider/". This is most likely related to a web server configuration that was not updated to deliver this folder directly. Please compare your configuration against the shipped rewrite rules in ".htaccess" for Apache or the provided one in the documentation for Nginx at it's [documentation page ↗](https://docs.nextcloud.com/server/27/go.php?to=admin-nginx). On Nginx those are typically the lines starting with "location ~" that need an update.

Maybe a change to the nginx config is necessary in the module
