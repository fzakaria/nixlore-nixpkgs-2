From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: Enabling rt-scheduler fails
Date: Tue, 07 Mar 2023 12:32:02 +0000
Message-ID: <219926.c1458093021@nixpkgs.nixlore.dev>
In-Reply-To: <219926@nixpkgs.nixlore.dev>
References: <219926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219926#issuecomment-1458093021
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you enable rtkit? Are you sure you have `security.rtkit.enable 
= true;` in your configuration?

On Mon, Mar 6 2023 at 20:26:27 -08:00:00, Luis O. 
***@***.***> wrote:
> Steps to reproduce the behavior:
> Enable rtkit
> Message ID: ***@***.***>
