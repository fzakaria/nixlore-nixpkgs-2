From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/using/overlays.xml: add AMD BLIS/LIBFLAME to the BLAS/LAPACK list
Date: Mon, 10 Aug 2020 13:49:55 +0000
Message-ID: <95083.patch.8ffc74313eb9@nixpkgs.nixlore.dev>
In-Reply-To: <95083@nixpkgs.nixlore.dev>
References: <95083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95083/commits/8ffc74313eb930c649a85375bdc89ad5add7566f
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/using/overlays.xml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/doc/using/overlays.xml b/doc/using/overlays.xml
index 3fa68e32a3c5..7f7c8bc42b55 100644
--- a/doc/using/overlays.xml
+++ b/doc/using/overlays.xml
@@ -184,6 +184,19 @@ self: super:
            The Nixpkgs attribute is <literal>mkl</literal>.
          </para>
        </listitem>
+       <listitem>
+         <para>
+           <link
+           xlink:href="https://developer.amd.com/amd-aocl/blas-library/">AMD
+           BLIS/LIBFLAME</link> (optimized for modern AMD x86_64 CPUs)
+         </para>
+         <para>
+          The AMD BLIS library, with attribute <literal>amd-blis</literal>,
+          provides a BLAS implementation. The complementary AMD LIBFLAME
+          library, with attribute <literal>amd-libflame</literal>, provides
+          a LAPACK implementation.
+         </para>
+       </listitem>
      </itemizedlist>
      <para>
        Introduced in <link
