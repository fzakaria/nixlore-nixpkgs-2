From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Wed, 09 Mar 2022 19:46:14 +0000
Message-ID: <163352.rc823020905@nixpkgs.nixlore.dev>
In-Reply-To: <163352.rc822188104@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.rc822188104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r823020905
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, stdenvNoCC, jdk11, makeWrapper, hicolor-icon-theme, fetchzip, fetchgit }:
> +
> +let
> +  pkgbuild = fetchgit {

Okay, I looked a bit more and I found a file `irpf.jar/IRPF-Licenses.txt` the header of it reads


> Termo Público de Cessão de Direito de Uso:
A Secretaria da Receita Federal do Brasil informa que o Programa 
Aplicativo para Preenchimento da Declaração de Ajuste Anual do 
Imposto de Renda de Pessoa Física do exercício de 2019, ano-calendário de 2018 (IRPF2019),
desenvolvido pelo SERPRO para a RFB, é objeto de propriedade intelectual da União 
e tem seu uso licenciado para o contribuinte, para ser utilizado exclusivamente 
para os fins a que se destina. Seu uso indiscriminado para finalidade 
diversa sujeita o responsável às penas da lei.

.... I dont speak Portuguese ... but when I ran it through google translate, it was more or less the same except some clear contextual translation errors also.... the year is different.
