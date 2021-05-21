From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pr-tracker: init at 1.0.0
Date: Fri, 21 May 2021 20:04:36 +0000
Message-ID: <123914.rc637201097@nixpkgs.nixlore.dev>
In-Reply-To: <123914.patch.91a94e58db6b@nixpkgs.nixlore.dev>
References: <123914@nixpkgs.nixlore.dev> <123914.patch.91a94e58db6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123914#discussion_r637201097
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pr-tracker/default.nix b/pkgs/servers/pr-tracker/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    description = "Nixpkgs pull request channel tracker";
> +    longDescription = ''
> +      A web server that displays the path a Nixpkgs pull request will take
> +      through the various release channels.
> +    '';
> +    platforms = platforms.linux;
> +    homepage = "https://git.qyliss.net/pr-tracker";
> +    license = licenses.mit;

Project isn't licensed under the MIT, but instead under the GNU Affero General Public License.
See: https://git.qyliss.net/pr-tracker/tree/README bottom of the page
